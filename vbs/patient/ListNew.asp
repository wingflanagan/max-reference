<%Option Explicit%>
<!!!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0//EN" "http://www.w3.org/TR/REC-html40/strict.dtd">
<html>

	<head>
		<meta http-equiv="content-type" content="text/html;charset=iso-8859-1">
		<meta name="generator" content="Adobe GoLive 4">
		<title>MAX Database</title>
		

<STYLE TYPE="text/css" MEDIA=all> 
.td1 {background:#EEEEEE;color:#000;border:1px solid #000;}
.th{background:blue;color:white;border:1px solid #000;}
A:link {COLOR: #0000EE;}
A:hover {COLOR: #0000EE;}
A:visited {COLOR: #0000EE;}
A:hover {COLOR: #0000EE;}
 
.div_freezepanes_wrapper{
position:relative;width:90%;height:800px;
overflow:hidden;background:#fff;border-style: ridge;
}
 
.div_verticalscroll{
position: absolute;right:0px;width:18px;height:100%;
background:#EAEAEA;border:1px solid #C0C0C0;
}
 
.buttonUp{
width:20px;position: absolute;top:2px;
}
 
.buttonDn{
width:20px;position: absolute;bottom:22px;
}
 
.div_horizontalscroll{
position: absolute;bottom:0px;width:100%;height:18px;
background:#EAEAEA;border:1px solid #C0C0C0;
}
 
.buttonRight{
width:20px;position: absolute;left:0px;padding-top:2px;
}
 
.buttonLeft{
width:20px;position: absolute;right:22px;padding-top:2px;
}
</STYLE>


	</head>

	<body >
		

				<div>
<h3>Freeze Panes html table like Excel in a scrollable div - Demo 2</h3>
 
 
<div class="div_freezepanes_wrapper">
 
<div class="div_verticalscroll" onmouseover="this.style.cursor='pointer'">
	<div style="height:50%;" onmousedown="upp();" onmouseup="upp(1);"><img class="buttonUp" src="images/uF035.png"></div>
	<div style="height:50%;" onmousedown="down();" onmouseup="down(1);"><img class="buttonDn" src="images/uF036.png"></div>
</div>
 
<div class="div_horizontalscroll" onmouseover="this.style.cursor='pointer'">
	<div style="float:left;width:50%;height:100%;" onmousedown="right();" onmouseup="right(1);"><img class="buttonRight" src="images/uF033.png"></div>
	<div style="float:right;width:50%;height:100%;" onmousedown="left();" onmouseup="left(1);"><img class="buttonLeft" src="images/uF034.png"></div>
</div>
 
<table id="t1" cellpadding=2 style="border:1px solid #000;">
 
<tr>
<th class="th" width="300px">PortID</th><th class="th">AirportName</th><th class="th">City</th><th class="th">St</th>
<th class="th">Latitiude</th><th class="th">LatiDeg</th><th class="th">LatiMin</th><th class="th">LatiSec</th>
<th class="th">LatiNS</th><th class="th">Longitude</th><th class="th">LongDeg</th><th class="th">LongMin</th>
<th class="th">LongSec</th><th class="th">LongEW</th><th class="th">FAASiteID</th>
 
</tr>
<tr onmouseover="this.style.background='#EEEEEE';" onmouseout="this.style.background='';">
<td class="td1">00M</td>
<td nowrap>THIGPEN FIELD</td>
<td nowrap>BAY SPRINGS</td>
<td nowrap>MS</td>
<td nowrap>31-57-13.553N</td>
<td nowrap>31</td>
<td nowrap>57</td>
<td nowrap>13.5530004501343</td>
 
<td nowrap>N</td>
<td nowrap>089-14-04.217W</td>
<td nowrap>89</td>
<td nowrap>14</td>
<td nowrap>4.21700000762939</td>
<td nowrap>W</td>
<td nowrap>11141.*A</td>
<td nowrap></td>
</tr>
<tr onmouseover="this.style.background='#EEEEEE';" onmouseout="this.style.background='';">
 
<td class="td1">00N</td>
<td nowrap>BUCKS</td>
<td nowrap>BRIDGETON</td>
<td nowrap>NJ</td>
<td nowrap>39-28-23.414N</td>
<td nowrap>39</td>
<td nowrap>28</td>
<td nowrap>23.4139995574951</td>
<td nowrap>N</td>
 
<td nowrap>075-11-06.665W</td>
<td nowrap>75</td>
<td nowrap>11</td>
<td nowrap>6.66499996185303</td>
<td nowrap>W</td>
<td nowrap>13566.*A</td>
<td nowrap></td>
</tr>
<tr onmouseover="this.style.background='#EEEEEE';" onmouseout="this.style.background='';">
<td class="td1">00R</td>
 
<td nowrap>LIVINGSTON MUNI</td>
<td nowrap>LIVINGSTON</td>
<td nowrap>TX</td>
<td nowrap>30-41-09.10N</td>
<td nowrap>30</td>
<td nowrap>41</td>
<td nowrap>9.10000038146973</td>
<td nowrap>N</td>
<td nowrap>095-01-04.54W</td>
 
<td nowrap>95</td>
<td nowrap>1</td>
<td nowrap>4.53999996185303</td>
<td nowrap>W</td>
<td nowrap>24226.1*A</td>
<td nowrap></td>
</tr>
<tr onmouseover="this.style.background='#EEEEEE';" onmouseout="this.style.background='';">
<td class="td1">00S</td>
<td nowrap>MC KENZIE BRIDGE STATE</td>
 
<td nowrap>MC KENZIE BRIDGE</td>
<td nowrap>OR</td>
<td nowrap>44-10-59.440N</td>
<td nowrap>44</td>
<td nowrap>10</td>
<td nowrap>59.439998626709</td>
<td nowrap>N</td>
<td nowrap>122-05-19.200W</td>
<td nowrap>122</td>
 
<td nowrap>5</td>
<td nowrap>19.2000007629395</td>
<td nowrap>W</td>
<td nowrap>19501.7*A</td>
<td nowrap></td>
</tr>
<tr onmouseover="this.style.background='#EEEEEE';" onmouseout="this.style.background='';">
<td class="td1">00V</td>
<td nowrap>MEADOW LAKE</td>
<td nowrap>COLORADO SPRINGS</td>
 
<td nowrap>CO</td>
<td nowrap>38-56-44.696N</td>
<td nowrap>38</td>
<td nowrap>56</td>
<td nowrap>44.6959991455078</td>
<td nowrap>N</td>
<td nowrap>104-34-11.616W</td>
<td nowrap>104</td>
<td nowrap>34</td>
 
<td nowrap>11.6160001754761</td>
<td nowrap>W</td>
<td nowrap>02544.*A</td>
<td nowrap></td>
</tr>
<tr onmouseover="this.style.background='#EEEEEE';" onmouseout="this.style.background='';">
<td class="td1">00Y</td>
<td nowrap>KAPAUN-WILSON FIELD</td>
<td nowrap>GRACEVILLE</td>
<td nowrap>MN</td>
 
<td nowrap>45-33-01.867N</td>
<td nowrap>45</td>
<td nowrap>33</td>
<td nowrap>1.86699998378754</td>
<td nowrap>N</td>
<td nowrap>096-27-05.220W</td>
<td nowrap>96</td>
<td nowrap>27</td>
<td nowrap>5.21999979019165</td>
 
<td nowrap>W</td>
<td nowrap>10710.21*A</td>
<td nowrap></td>
</tr>
<tr onmouseover="this.style.background='#EEEEEE';" onmouseout="this.style.background='';">
<td class="td1">01A</td>
<td nowrap>PURKEYPILE</td>
<td nowrap>PURKEYPILE</td>
<td nowrap>AK</td>
<td nowrap>62-56-36.999N</td>
 
<td nowrap>62</td>
<td nowrap>56</td>
<td nowrap>36.9990005493164</td>
<td nowrap>N</td>
<td nowrap>152-16-12.059W</td>
<td nowrap>152</td>
<td nowrap>16</td>
<td nowrap>12.0590000152588</td>
<td nowrap>W</td>
 
<td nowrap>50620.5*A</td>
<td nowrap></td>
</tr>
<tr onmouseover="this.style.background='#EEEEEE';" onmouseout="this.style.background='';">
<td class="td1">01C</td>
<td nowrap>GRANT</td>
<td nowrap>GRANT</td>
<td nowrap>MI</td>
<td nowrap>43-20-30.079N</td>
<td nowrap>43</td>
 
<td nowrap>20</td>
<td nowrap>30.0790004730225</td>
<td nowrap>N</td>
<td nowrap>085-46-30.171W</td>
<td nowrap>85</td>
<td nowrap>46</td>
<td nowrap>30.1709995269775</td>
<td nowrap>W</td>
<td nowrap>09854.*A</td>
 
<td nowrap></td>
</tr>
<tr onmouseover="this.style.background='#EEEEEE';" onmouseout="this.style.background='';">
<td class="td1">01G</td>
<td nowrap>PERRY-WARSAW</td>
<td nowrap>PERRY</td>
<td nowrap>NY</td>
<td nowrap>42-44-30.221N</td>
<td nowrap>42</td>
<td nowrap>44</td>
 
<td nowrap>30.2210006713867</td>
<td nowrap>N</td>
<td nowrap>078-02-59.028W</td>
<td nowrap>78</td>
<td nowrap>2</td>
<td nowrap>59.0279998779297</td>
<td nowrap>W</td>
<td nowrap>15942.*A</td>
<td nowrap></td>
 
</tr>
<tr onmouseover="this.style.background='#EEEEEE';" onmouseout="this.style.background='';">
<td class="td1">01J</td>
<td nowrap>HILLIARD AIRPARK</td>
<td nowrap>HILLIARD</td>
<td nowrap>FL</td>
<td nowrap>30-41-16.845N</td>
<td nowrap>30</td>
<td nowrap>41</td>
<td nowrap>16.8449993133545</td>
 
<td nowrap>N</td>
<td nowrap>081-54-21.398W</td>
<td nowrap>81</td>
<td nowrap>54</td>
<td nowrap>21.3980007171631</td>
<td nowrap>W</td>
<td nowrap>03230.81*A</td>
<td nowrap></td>
</tr>
<tr onmouseover="this.style.background='#EEEEEE';" onmouseout="this.style.background='';">
 
<td class="td1">01K</td>
<td nowrap>CALDWELL MUNI</td>
<td nowrap>CALDWELL</td>
<td nowrap>KS</td>
<td nowrap>37-02-10.089N</td>
<td nowrap>37</td>
<td nowrap>2</td>
<td nowrap>10.08899974823</td>
<td nowrap>N</td>
 
<td nowrap>097-35-11.178W</td>
<td nowrap>97</td>
<td nowrap>35</td>
<td nowrap>11.1780004501343</td>
<td nowrap>W</td>
<td nowrap>06510.*A</td>
<td nowrap></td>
</tr>
<tr onmouseover="this.style.background='#EEEEEE';" onmouseout="this.style.background='';">
<td class="td1">01M</td>
 
<td nowrap>TISHOMINGO COUNTY</td>
<td nowrap>BELMONT</td>
<td nowrap>MS</td>
<td nowrap>34-29-30N</td>
<td nowrap>34</td>
<td nowrap>29</td>
<td nowrap>30</td>
<td nowrap>N</td>
<td nowrap>088-12-04W</td>
 
<td nowrap>88</td>
<td nowrap>12</td>
<td nowrap>4</td>
<td nowrap>W</td>
<td nowrap>11142.4*A</td>
<td nowrap></td>
</tr>
<tr onmouseover="this.style.background='#EEEEEE';" onmouseout="this.style.background='';">
<td class="td1">01U</td>
<td nowrap>DUCKWATER</td>
 
<td nowrap>DUCKWATER</td>
<td nowrap>NV</td>
<td nowrap>38-51-05.759N</td>
<td nowrap>38</td>
<td nowrap>51</td>
<td nowrap>5.75899982452393</td>
<td nowrap>N</td>
<td nowrap>115-38-01.129W</td>
<td nowrap>115</td>
 
<td nowrap>38</td>
<td nowrap>1.12899994850159</td>
<td nowrap>W</td>
<td nowrap>13047.01*A</td>
<td nowrap></td>
</tr>
<tr onmouseover="this.style.background='#EEEEEE';" onmouseout="this.style.background='';">
<td class="td1">01V</td>
<td nowrap>AURORA AIRPARK</td>
<td nowrap>AURORA</td>
 
<td nowrap>CO</td>
<td nowrap>39-43-58.953N</td>
<td nowrap>39</td>
<td nowrap>43</td>
<td nowrap>58.9529991149902</td>
<td nowrap>N</td>
<td nowrap>104-39-17.884W</td>
<td nowrap>104</td>
<td nowrap>39</td>
 
<td nowrap>17.8840007781982</td>
<td nowrap>W</td>
<td nowrap>02517.4*A</td>
<td nowrap></td>
</tr>
<tr onmouseover="this.style.background='#EEEEEE';" onmouseout="this.style.background='';">
<td class="td1">02A</td>
<td nowrap>GRAGG-WADE FIELD</td>
<td nowrap>CLANTON</td>
<td nowrap>AL</td>
 
<td nowrap>32-51-01.752N</td>
<td nowrap>32</td>
<td nowrap>51</td>
<td nowrap>1.75199997425079</td>
<td nowrap>N</td>
<td nowrap>086-36-41.232W</td>
<td nowrap>86</td>
<td nowrap>36</td>
<td nowrap>41.2319984436035</td>
 
<td nowrap>W</td>
<td nowrap>00233.*A</td>
<td nowrap></td>
</tr>
<tr onmouseover="this.style.background='#EEEEEE';" onmouseout="this.style.background='';">
<td class="td1">02C</td>
<td nowrap>CAPITOL</td>
<td nowrap>BROOKFIELD</td>
<td nowrap>WI</td>
<td nowrap>43-05-15.036N</td>
 
<td nowrap>43</td>
<td nowrap>5</td>
<td nowrap>15.03600025177</td>
<td nowrap>N</td>
<td nowrap>088-10-40.329W</td>
<td nowrap>88</td>
<td nowrap>10</td>
<td nowrap>40.3289985656738</td>
<td nowrap>W</td>
 
<td nowrap>27065.8*A</td>
<td nowrap></td>
</tr>
<tr onmouseover="this.style.background='#EEEEEE';" onmouseout="this.style.background='';">
<td class="td1">02G</td>
<td nowrap>COLUMBIANA COUNTY</td>
<td nowrap>EAST LIVERPOOL</td>
<td nowrap>OH</td>
<td nowrap>40-40-23.926N</td>
<td nowrap>40</td>
 
<td nowrap>40</td>
<td nowrap>23.9260005950928</td>
<td nowrap>N</td>
<td nowrap>080-38-29.063W</td>
<td nowrap>80</td>
<td nowrap>38</td>
<td nowrap>29.0629997253418</td>
<td nowrap>W</td>
<td nowrap>17881.*A</td>
 
<td nowrap></td>
</tr>
<tr onmouseover="this.style.background='#EEEEEE';" onmouseout="this.style.background='';">
<td class="td1">02K</td>
<td nowrap>ARROWHEAD</td>
<td nowrap>ST LOUIS</td>
<td nowrap>MO</td>
<td nowrap>38-41-47.688N</td>
<td nowrap>38</td>
<td nowrap>41</td>
 
<td nowrap>47.6879997253418</td>
<td nowrap>N</td>
<td nowrap>090-31-11.935W</td>
<td nowrap>90</td>
<td nowrap>31</td>
<td nowrap>11.9350004196167</td>
<td nowrap>W</td>
<td nowrap>12076.3*A</td>
<td nowrap></td>
 
</tr>
<tr onmouseover="this.style.background='#EEEEEE';" onmouseout="this.style.background='';">
<td class="td1">02T</td>
<td nowrap>WISE RIVER</td>
<td nowrap>WISE RIVER</td>
<td nowrap>MT</td>
<td nowrap>45-46-08.732N</td>
<td nowrap>45</td>
<td nowrap>46</td>
<td nowrap>8.73200035095215</td>
 
<td nowrap>N</td>
<td nowrap>112-58-54.134W</td>
<td nowrap>112</td>
<td nowrap>58</td>
<td nowrap>54.1339988708496</td>
<td nowrap>W</td>
<td nowrap>12572.*A</td>
<td nowrap></td>
</tr>
<tr onmouseover="this.style.background='#EEEEEE';" onmouseout="this.style.background='';">
 
<td class="td1">02Y</td>
<td nowrap>GREENBUSH MUNI</td>
<td nowrap>GREENBUSH</td>
<td nowrap>MN</td>
<td nowrap>48-40-59.915N</td>
<td nowrap>48</td>
<td nowrap>40</td>
<td nowrap>59.9150009155273</td>
<td nowrap>N</td>
 
<td nowrap>096-11-31.057W</td>
<td nowrap>96</td>
<td nowrap>11</td>
<td nowrap>31.056999206543</td>
<td nowrap>W</td>
<td nowrap>10727.*A</td>
<td nowrap></td>
</tr>
<tr onmouseover="this.style.background='#EEEEEE';" onmouseout="this.style.background='';">
<td class="td1">03I</td>
 
<td nowrap>CLARKS DREAM STRIP</td>
<td nowrap>CIRCLEVILLE</td>
<td nowrap>OH</td>
<td nowrap>39-38-39.224N</td>
<td nowrap>39</td>
<td nowrap>38</td>
<td nowrap>39.2239990234375</td>
<td nowrap>N</td>
<td nowrap>083-01-05.660W</td>
 
<td nowrap>83</td>
<td nowrap>1</td>
<td nowrap>5.65999984741211</td>
<td nowrap>W</td>
<td nowrap>17742.2*A</td>
<td nowrap></td>
</tr>
<tr onmouseover="this.style.background='#EEEEEE';" onmouseout="this.style.background='';">
<td class="td1">03M</td>
<td nowrap>LAKESIDE MARINA</td>
 
<td nowrap>EAST WINTHROP</td>
<td nowrap>ME</td>
<td nowrap>44-19-15.247N</td>
<td nowrap>44</td>
<td nowrap>19</td>
<td nowrap>15.2469997406006</td>
<td nowrap>N</td>
<td nowrap>069-53-22.175W</td>
<td nowrap>69</td>
 
<td nowrap>53</td>
<td nowrap>22.1749992370605</td>
<td nowrap>W</td>
<td nowrap>07964.5*C</td>
<td nowrap></td>
</tr>
<tr onmouseover="this.style.background='#EEEEEE';" onmouseout="this.style.background='';">
<td class="td1">03N</td>
<td nowrap>UTIRIK</td>
<td nowrap>UTIRIK ISLAND</td>
 
<td nowrap>MH</td>
<td nowrap>11-14-00N</td>
<td nowrap>11</td>
<td nowrap>14</td>
<td nowrap></td>
<td nowrap>N</td>
<td nowrap>169-51-00E</td>
<td nowrap>169</td>
<td nowrap>51</td>
 
<td nowrap></td>
<td nowrap>E</td>
<td nowrap>51538.*A</td>
<td nowrap></td>
</tr>
<tr onmouseover="this.style.background='#EEEEEE';" onmouseout="this.style.background='';">
<td class="td1">03S</td>
<td nowrap>SANDY RIVER</td>
<td nowrap>SANDY</td>
<td nowrap>OR</td>
<td nowrap>45-24-06.433N</td>
 
<td nowrap>45</td>
<td nowrap>24</td>
<td nowrap>6.43300008773804</td>
<td nowrap>N</td>
<td nowrap>122-13-43.312W</td>
<td nowrap>122</td>
<td nowrap>13</td>
<td nowrap>43.3120002746582</td>
<td nowrap>W</td>
 
<td nowrap>19596.1*A</td>
<td nowrap></td>
</tr>
<tr onmouseover="this.style.background='#EEEEEE';" onmouseout="this.style.background='';">
<td class="td1">03XS</td>
<td nowrap>JIM HOGG COUNTY</td>
<td nowrap>HEBBRONVILLE</td>
<td nowrap>TX</td>
<td nowrap>27-20-58.535N</td>
<td nowrap>27</td>
 
<td nowrap>20</td>
<td nowrap>58.5349998474121</td>
<td nowrap>N</td>
<td nowrap>098-44-13.071W</td>
<td nowrap>98</td>
<td nowrap>44</td>
<td nowrap>13.0710000991821</td>
<td nowrap>W</td>
<td nowrap>24030.121*A</td>
 
<td nowrap></td>
</tr>
<tr onmouseover="this.style.background='#EEEEEE';" onmouseout="this.style.background='';">
<td class="td1">04A</td>
<td nowrap>FRANK SIKES</td>
<td nowrap>LUVERNE</td>
<td nowrap>AL</td>
<td nowrap>31-44-10.561N</td>
<td nowrap>31</td>
<td nowrap>44</td>
 
<td nowrap>10.5609998703003</td>
<td nowrap>N</td>
<td nowrap>086-15-44.858W</td>
<td nowrap>86</td>
<td nowrap>15</td>
<td nowrap>44.8580017089844</td>
<td nowrap>W</td>
<td nowrap>00425.1*A</td>
<td nowrap></td>
 
</tr>
<tr onmouseover="this.style.background='#EEEEEE';" onmouseout="this.style.background='';">
<td class="td1">04F</td>
<td nowrap>DE LEON MUNI</td>
<td nowrap>DE LEON</td>
<td nowrap>TX</td>
<td nowrap>32-05-55.508N</td>
<td nowrap>32</td>
<td nowrap>5</td>
<td nowrap>55.507999420166</td>
 
<td nowrap>N</td>
<td nowrap>098-31-31.175W</td>
<td nowrap>98</td>
<td nowrap>31</td>
<td nowrap>31.1749992370605</td>
<td nowrap>W</td>
<td nowrap>23740.1*A</td>
<td nowrap></td>
</tr>
<tr onmouseover="this.style.background='#EEEEEE';" onmouseout="this.style.background='';">
 
<td class="td1">04G</td>
<td nowrap>LANSDOWNE</td>
<td nowrap>YOUNGSTOWN</td>
<td nowrap>OH</td>
<td nowrap>41-07-49.708N</td>
<td nowrap>41</td>
<td nowrap>7</td>
<td nowrap>49.7080001831055</td>
<td nowrap>N</td>
 
<td nowrap>080-37-10.466W</td>
<td nowrap>80</td>
<td nowrap>37</td>
<td nowrap>10.4659996032715</td>
<td nowrap>W</td>
<td nowrap>18744.*A</td>
<td nowrap></td>
</tr>
<tr onmouseover="this.style.background='#EEEEEE';" onmouseout="this.style.background='';">
<td class="td1">04I</td>
 
<td nowrap>COLUMBUS SOUTHWEST</td>
<td nowrap>COLUMBUS</td>
<td nowrap>OH</td>
<td nowrap>39-54-40.224N</td>
<td nowrap>39</td>
<td nowrap>54</td>
<td nowrap>40.2239990234375</td>
<td nowrap>N</td>
<td nowrap>083-11-19.685W</td>
 
<td nowrap>83</td>
<td nowrap>11</td>
<td nowrap>19.6849994659424</td>
<td nowrap>W</td>
<td nowrap>17788.1*A</td>
<td nowrap></td>
</tr>
<tr onmouseover="this.style.background='#EEEEEE';" onmouseout="this.style.background='';">
<td class="td1">04J</td>
<td nowrap>DARLINGTON COUNTY JETPORT</td>
 
<td nowrap>DARLINGTON</td>
<td nowrap>SC</td>
<td nowrap>34-26-56.961N</td>
<td nowrap>34</td>
<td nowrap>26</td>
<td nowrap>56.9609985351563</td>
<td nowrap>N</td>
<td nowrap>079-53-25.333W</td>
<td nowrap>79</td>
 
<td nowrap>53</td>
<td nowrap>25.3330001831055</td>
<td nowrap>W</td>
<td nowrap>22232.*A</td>
<td nowrap></td>
</tr>
<tr onmouseover="this.style.background='#EEEEEE';" onmouseout="this.style.background='';">
<td class="td1">04M</td>
<td nowrap>CALHOUN COUNTY</td>
<td nowrap>PITTSBORO</td>
 
<td nowrap>MS</td>
<td nowrap>33-55-48.404N</td>
<td nowrap>33</td>
<td nowrap>55</td>
<td nowrap>48.4039993286133</td>
<td nowrap>N</td>
<td nowrap>089-20-34.267W</td>
<td nowrap>89</td>
<td nowrap>20</td>
 
<td nowrap>34.2669982910156</td>
<td nowrap>W</td>
<td nowrap>11395.*A</td>
<td nowrap></td>
</tr>
<tr onmouseover="this.style.background='#EEEEEE';" onmouseout="this.style.background='';">
<td class="td1">04U</td>
<td nowrap>KIRKEBY RANCH</td>
<td nowrap>ELY</td>
<td nowrap>NV</td>
 
<td nowrap>38-54-14.810N</td>
<td nowrap>38</td>
<td nowrap>54</td>
<td nowrap>14.8100004196167</td>
<td nowrap>N</td>
<td nowrap>114-23-22.994W</td>
<td nowrap>114</td>
<td nowrap>23</td>
<td nowrap>22.9939994812012</td>
 
<td nowrap>W</td>
<td nowrap>13051.03*A</td>
<td nowrap></td>
</tr>
<tr onmouseover="this.style.background='#EEEEEE';" onmouseout="this.style.background='';">
<td class="td1">04V</td>
<td nowrap>SAGUACHE MUNI</td>
<td nowrap>SAGUACHE</td>
<td nowrap>CO</td>
<td nowrap>38-05-50.000N</td>
 
<td nowrap>38</td>
<td nowrap>5</td>
<td nowrap>50</td>
<td nowrap>N</td>
<td nowrap>106-10-07.086W</td>
<td nowrap>106</td>
<td nowrap>10</td>
<td nowrap>7.08599996566772</td>
<td nowrap>W</td>
 
<td nowrap>02717.*A</td>
<td nowrap></td>
</tr>
<tr onmouseover="this.style.background='#EEEEEE';" onmouseout="this.style.background='';">
<td class="td1">04Y</td>
<td nowrap>HAWLEY MUNI</td>
<td nowrap>HAWLEY</td>
<td nowrap>MN</td>
<td nowrap>46-53-01.856N</td>
<td nowrap>46</td>
 
<td nowrap>53</td>
<td nowrap>1.85599994659424</td>
<td nowrap>N</td>
<td nowrap>096-21-03.235W</td>
<td nowrap>96</td>
<td nowrap>21</td>
<td nowrap>3.23499989509583</td>
<td nowrap>W</td>
<td nowrap>10734.8*A</td>
 
<td nowrap></td>
</tr>
<tr onmouseover="this.style.background='#EEEEEE';" onmouseout="this.style.background='';">
<td class="td1">05A</td>
<td nowrap>CASCABEL AIR PARK</td>
<td nowrap>TUCSON</td>
<td nowrap>AZ</td>
<td nowrap>32-18-00.264N</td>
<td nowrap>32</td>
<td nowrap>18</td>
 
<td nowrap>0.263999998569489</td>
<td nowrap>N</td>
<td nowrap>110-21-54.279W</td>
<td nowrap>110</td>
<td nowrap>21</td>
<td nowrap>54.2789993286133</td>
<td nowrap>W</td>
<td nowrap>00812.1*A</td>
<td nowrap></td>
 
</tr>
<tr onmouseover="this.style.background='#EEEEEE';" onmouseout="this.style.background='';">
<td class="td1">05B</td>
<td nowrap>VAN BUREN</td>
<td nowrap>VAN BUREN</td>
<td nowrap>ME</td>
<td nowrap>47-09-32.155N</td>
<td nowrap>47</td>
<td nowrap>9</td>
<td nowrap>32.1549987792969</td>
 
<td nowrap>N</td>
<td nowrap>067-55-55.086W</td>
<td nowrap>67</td>
<td nowrap>55</td>
<td nowrap>55.0859985351563</td>
<td nowrap>W</td>
<td nowrap>08370.01*C</td>
<td nowrap></td>
</tr>
<tr onmouseover="this.style.background='#EEEEEE';" onmouseout="this.style.background='';">
 
<td class="td1">05C</td>
<td nowrap>GRIFFITH-MERRILLVILLE</td>
<td nowrap>GRIFFITH</td>
<td nowrap>IN</td>
<td nowrap>41-31-10.629N</td>
<td nowrap>41</td>
<td nowrap>31</td>
<td nowrap>10.628999710083</td>
<td nowrap>N</td>
 
<td nowrap>087-24-03.936W</td>
<td nowrap>87</td>
<td nowrap>24</td>
<td nowrap>3.93600010871887</td>
<td nowrap>W</td>
<td nowrap>05327.*A</td>
<td nowrap></td>
</tr>
<tr onmouseover="this.style.background='#EEEEEE';" onmouseout="this.style.background='';">
<td class="td1">05D</td>
 
<td nowrap>NEW TOWN MUNI</td>
<td nowrap>NEW TOWN</td>
<td nowrap>ND</td>
<td nowrap>47-58-01.052N</td>
<td nowrap>47</td>
<td nowrap>58</td>
<td nowrap>1.05200004577637</td>
<td nowrap>N</td>
<td nowrap>102-28-40.648W</td>
 
<td nowrap>102</td>
<td nowrap>28</td>
<td nowrap>40.6479988098145</td>
<td nowrap>W</td>
<td nowrap>17433.7*A</td>
<td nowrap></td>
</tr>
<tr onmouseover="this.style.background='#EEEEEE';" onmouseout="this.style.background='';">
<td class="td1">05F</td>
<td nowrap>CITY-COUNTY</td>
 
<td nowrap>GATESVILLE</td>
<td nowrap>TX</td>
<td nowrap>31-25-16.592N</td>
<td nowrap>31</td>
<td nowrap>25</td>
<td nowrap>16.5919990539551</td>
<td nowrap>N</td>
<td nowrap>097-47-49.084W</td>
<td nowrap>97</td>
 
<td nowrap>47</td>
<td nowrap>49.0839996337891</td>
<td nowrap>W</td>
<td nowrap>23930.2*A</td>
<td nowrap></td>
</tr>
<tr onmouseover="this.style.background='#EEEEEE';" onmouseout="this.style.background='';">
<td class="td1">05M</td>
<td nowrap>PAULS VALLEY GENERAL HOSPITAL</td>
<td nowrap>PAULS VALLEY</td>
 
<td nowrap>OK</td>
<td nowrap>34-43-00.293N</td>
<td nowrap>34</td>
<td nowrap>43</td>
<td nowrap>0.293000012636185</td>
<td nowrap>N</td>
<td nowrap>097-13-01.081W</td>
<td nowrap>97</td>
<td nowrap>13</td>
 
<td nowrap>1.0809999704361</td>
<td nowrap>W</td>
<td nowrap>19148.02*H</td>
<td nowrap></td>
</tr>
<tr onmouseover="this.style.background='#EEEEEE';" onmouseout="this.style.background='';">
<td class="td1">05S</td>
<td nowrap>VERNONIA AIRFIELD</td>
<td nowrap>VERNONIA</td>
<td nowrap>OR</td>
 
<td nowrap>45-51-05.401N</td>
<td nowrap>45</td>
<td nowrap>51</td>
<td nowrap>5.40100002288818</td>
<td nowrap>N</td>
<td nowrap>123-14-29.419W</td>
<td nowrap>123</td>
<td nowrap>14</td>
<td nowrap>29.4190006256104</td>
 
<td nowrap>W</td>
<td nowrap>19631.*A</td>
<td nowrap></td>
</tr>
<tr onmouseover="this.style.background='#EEEEEE';" onmouseout="this.style.background='';">
<td class="td1">05U</td>
<td nowrap>EUREKA</td>
<td nowrap>EUREKA</td>
<td nowrap>NV</td>
<td nowrap>39-36-15N</td>
 
<td nowrap>39</td>
<td nowrap>36</td>
<td nowrap>15</td>
<td nowrap>N</td>
<td nowrap>116-00-18.215W</td>
<td nowrap>116</td>
<td nowrap></td>
<td nowrap>18.2150001525879</td>
<td nowrap>W</td>
 
<td nowrap>13054.*A</td>
<td nowrap></td>
</tr>
<tr onmouseover="this.style.background='#EEEEEE';" onmouseout="this.style.background='';">
<td class="td1">05V</td>
<td nowrap>BLANCA</td>
<td nowrap>BLANCA</td>
<td nowrap>CO</td>
<td nowrap>37-24-40.029N</td>
<td nowrap>37</td>
 
<td nowrap>24</td>
<td nowrap>40.0289993286133</td>
<td nowrap>N</td>
<td nowrap>105-33-06.048W</td>
<td nowrap>105</td>
<td nowrap>33</td>
<td nowrap>6.0479998588562</td>
<td nowrap>W</td>
<td nowrap>02521.*A</td>
 
<td nowrap></td>
</tr>
<tr onmouseover="this.style.background='#EEEEEE';" onmouseout="this.style.background='';">
<td class="td1">05Y</td>
<td nowrap>HENNING MUNI</td>
<td nowrap>HENNING</td>
<td nowrap>MN</td>
<td nowrap>46-18-13.860N</td>
<td nowrap>46</td>
<td nowrap>18</td>
 
<td nowrap>13.8599996566772</td>
<td nowrap>N</td>
<td nowrap>095-26-22.137W</td>
<td nowrap>95</td>
<td nowrap>26</td>
<td nowrap>22.136999130249</td>
<td nowrap>W</td>
<td nowrap>10736.02*A</td>
<td nowrap></td>
 
</tr>
<tr onmouseover="this.style.background='#EEEEEE';" onmouseout="this.style.background='';">
<td class="td1">06A</td>
<td nowrap>MOTON FIELD MUNICIPAL</td>
<td nowrap>TUSKEGEE</td>
<td nowrap>AL</td>
<td nowrap>32-27-37.698N</td>
<td nowrap>32</td>
<td nowrap>27</td>
<td nowrap>37.6980018615723</td>
 
<td nowrap>N</td>
<td nowrap>085-40-48.130W</td>
<td nowrap>85</td>
<td nowrap>40</td>
<td nowrap>48.1300010681152</td>
<td nowrap>W</td>
<td nowrap>00561.*A</td>
<td nowrap></td>
</tr>
<tr onmouseover="this.style.background='#EEEEEE';" onmouseout="this.style.background='';">
 
<td class="td1">06B</td>
<td nowrap>LUCKY LANDING MARINA AND SPB</td>
<td nowrap>BANGOR</td>
<td nowrap>ME</td>
<td nowrap>44-54-25.248N</td>
<td nowrap>44</td>
<td nowrap>54</td>
<td nowrap>25.2479991912842</td>
<td nowrap>N</td>
 
<td nowrap>068-48-18.130W</td>
<td nowrap>68</td>
<td nowrap>48</td>
<td nowrap>18.1299991607666</td>
<td nowrap>W</td>
<td nowrap>07825.03*C</td>
<td nowrap></td>
</tr>
<tr onmouseover="this.style.background='#EEEEEE';" onmouseout="this.style.background='';">
<td class="td1">06C</td>
 
<td nowrap>SCHAUMBURG REGIONAL</td>
<td nowrap>CHICAGO/SCHAUMBURG</td>
<td nowrap>IL</td>
<td nowrap>41-59-21.63N</td>
<td nowrap>41</td>
<td nowrap>59</td>
<td nowrap>21.6299991607666</td>
<td nowrap>N</td>
<td nowrap>088-06-04.47W</td>
 
<td nowrap>88</td>
<td nowrap>6</td>
<td nowrap>4.46999979019165</td>
<td nowrap>W</td>
<td nowrap>04518.8*A</td>
<td nowrap></td>
</tr>
<tr onmouseover="this.style.background='#EEEEEE';" onmouseout="this.style.background='';">
<td class="td1">06D</td>
<td nowrap>ROLLA MUNI</td>
 
<td nowrap>ROLLA</td>
<td nowrap>ND</td>
<td nowrap>48-53-03.65N</td>
<td nowrap>48</td>
<td nowrap>53</td>
<td nowrap>3.65000009536743</td>
<td nowrap>N</td>
<td nowrap>099-37-13.44W</td>
<td nowrap>99</td>
 
<td nowrap>37</td>
<td nowrap>13.4399995803833</td>
<td nowrap>W</td>
<td nowrap>17454.*A</td>
<td nowrap></td>
</tr>
<tr onmouseover="this.style.background='#EEEEEE';" onmouseout="this.style.background='';">
<td class="td1">06H</td>
<td nowrap>HAWARDEN</td>
<td nowrap>HAWARDEN</td>
 
<td nowrap>IA</td>
<td nowrap>42-59-54.957N</td>
<td nowrap>42</td>
<td nowrap>59</td>
<td nowrap>54.9570007324219</td>
<td nowrap>N</td>
<td nowrap>096-28-51.110W</td>
<td nowrap>96</td>
<td nowrap>28</td>
 
<td nowrap>51.1100006103516</td>
<td nowrap>W</td>
<td nowrap>06050.*H</td>
<td nowrap></td>
</tr>
<tr onmouseover="this.style.background='#EEEEEE';" onmouseout="this.style.background='';">
<td class="td1">06I</td>
<td nowrap>PATOKA RESERVOIR LANDING AREA</td>
<td nowrap>FRENCH LICK</td>
<td nowrap>IN</td>
 
<td nowrap>38-26-00.199N</td>
<td nowrap>38</td>
<td nowrap>26</td>
<td nowrap>0.199000000953674</td>
<td nowrap>N</td>
<td nowrap>086-41-27.968W</td>
<td nowrap>86</td>
<td nowrap>41</td>
<td nowrap>27.9680004119873</td>
 
<td nowrap>W</td>
<td nowrap>05296.11*C</td>
<td nowrap></td>
</tr>
<tr onmouseover="this.style.background='#EEEEEE';" onmouseout="this.style.background='';">
<td class="td1">06M</td>
<td nowrap>EUPORA</td>
<td nowrap>EUPORA</td>
<td nowrap>MS</td>
<td nowrap>33-32-04.437N</td>
 
<td nowrap>33</td>
<td nowrap>32</td>
<td nowrap>4.43699979782104</td>
<td nowrap>N</td>
<td nowrap>089-18-45.249W</td>
<td nowrap>89</td>
<td nowrap>18</td>
<td nowrap>45.2490005493164</td>
<td nowrap>W</td>
 
<td nowrap>11219.1*A</td>
<td nowrap></td>
</tr>
<tr onmouseover="this.style.background='#EEEEEE';" onmouseout="this.style.background='';">
<td class="td1">06N</td>
<td nowrap>RANDALL</td>
<td nowrap>MIDDLETOWN</td>
<td nowrap>NY</td>
<td nowrap>41-25-53.637N</td>
<td nowrap>41</td>
 
<td nowrap>25</td>
<td nowrap>53.6370010375977</td>
<td nowrap>N</td>
<td nowrap>074-23-38.058W</td>
<td nowrap>74</td>
<td nowrap>23</td>
<td nowrap>38.0579986572266</td>
<td nowrap>W</td>
<td nowrap>15684.*A</td>
 
<td nowrap></td>
</tr>
<tr onmouseover="this.style.background='#EEEEEE';" onmouseout="this.style.background='';">
<td class="td1">06R</td>
<td nowrap>GRAWUNDER FIELD</td>
<td nowrap>BELLVILLE</td>
<td nowrap>TX</td>
<td nowrap>29-56-30.812N</td>
<td nowrap>29</td>
<td nowrap>56</td>
 
<td nowrap>30.8120002746582</td>
<td nowrap>N</td>
<td nowrap>096-14-45.868W</td>
<td nowrap>96</td>
<td nowrap>14</td>
<td nowrap>45.8680000305176</td>
<td nowrap>W</td>
<td nowrap>23421.*A</td>
<td nowrap></td>
 
</tr>
<tr onmouseover="this.style.background='#EEEEEE';" onmouseout="this.style.background='';">
<td class="td1">06U</td>
<td nowrap>JACKPOT/HAYDEN FIELD</td>
<td nowrap>JACKPOT</td>
<td nowrap>NV</td>
<td nowrap>41-58-33.680N</td>
<td nowrap>41</td>
<td nowrap>58</td>
<td nowrap>33.6800003051758</td>
 
<td nowrap>N</td>
<td nowrap>114-39-29.128W</td>
<td nowrap>114</td>
<td nowrap>39</td>
<td nowrap>29.1280002593994</td>
<td nowrap>W</td>
<td nowrap>13079.25*A</td>
<td nowrap></td>
</tr>
<tr onmouseover="this.style.background='#EEEEEE';" onmouseout="this.style.background='';">
 
<td class="td1">06Y</td>
<td nowrap>HERMAN MUNI</td>
<td nowrap>HERMAN</td>
<td nowrap>MN</td>
<td nowrap>45-49-47.858N</td>
<td nowrap>45</td>
<td nowrap>49</td>
<td nowrap>47.8580017089844</td>
<td nowrap>N</td>
 
<td nowrap>096-09-38.212W</td>
<td nowrap>96</td>
<td nowrap>9</td>
<td nowrap>38.2120018005371</td>
<td nowrap>W</td>
<td nowrap>10736.3*A</td>
<td nowrap></td>
</tr>
<tr onmouseover="this.style.background='#EEEEEE';" onmouseout="this.style.background='';">
<td class="td1">07A</td>
 
<td nowrap>FRANKLIN FIELD</td>
<td nowrap>UNION SPRINGS</td>
<td nowrap>AL</td>
<td nowrap>32-10-00.531N</td>
<td nowrap>32</td>
<td nowrap>10</td>
<td nowrap>0.531000018119812</td>
<td nowrap>N</td>
<td nowrap>085-48-34.826W</td>
 
<td nowrap>85</td>
<td nowrap>48</td>
<td nowrap>34.826000213623</td>
<td nowrap>W</td>
<td nowrap>00565.*A</td>
<td nowrap></td>
</tr>
<tr onmouseover="this.style.background='#EEEEEE';" onmouseout="this.style.background='';">
<td class="td1">07B</td>
<td nowrap>BLUE HILL</td>
 
<td nowrap>BLUE HILL</td>
<td nowrap>ME</td>
<td nowrap>44-26-45.276N</td>
<td nowrap>44</td>
<td nowrap>26</td>
<td nowrap>45.2760009765625</td>
<td nowrap>N</td>
<td nowrap>068-33-58.083W</td>
<td nowrap>68</td>
 
<td nowrap>33</td>
<td nowrap>58.0830001831055</td>
<td nowrap>W</td>
<td nowrap>07857.*A</td>
<td nowrap></td>
</tr>
<tr onmouseover="this.style.background='#EEEEEE';" onmouseout="this.style.background='';">
<td class="td1">07C</td>
<td nowrap>DE KALB COUNTY</td>
<td nowrap>AUBURN</td>
 
<td nowrap>IN</td>
<td nowrap>41-18-25.8N</td>
<td nowrap>41</td>
<td nowrap>18</td>
<td nowrap>25.7999992370605</td>
<td nowrap>N</td>
<td nowrap>085-03-51.6W</td>
<td nowrap>85</td>
<td nowrap>3</td>
 
<td nowrap>51.5999984741211</td>
<td nowrap>W</td>
<td nowrap>05101.1*A</td>
<td nowrap></td>
</tr>
<tr onmouseover="this.style.background='#EEEEEE';" onmouseout="this.style.background='';">
<td class="td1">07D</td>
<td nowrap>TACKABERRY</td>
<td nowrap>AVOCA</td>
<td nowrap>MI</td>
 
<td nowrap>43-03-48.096N</td>
<td nowrap>43</td>
<td nowrap>3</td>
<td nowrap>48.0960006713867</td>
<td nowrap>N</td>
<td nowrap>082-43-29.735W</td>
<td nowrap>82</td>
<td nowrap>43</td>
<td nowrap>29.7350006103516</td>
 
<td nowrap>W</td>
<td nowrap>09530.9*A</td>
<td nowrap></td>
</tr>
<tr onmouseover="this.style.background='#EEEEEE';" onmouseout="this.style.background='';">
<td class="td1">07F</td>
<td nowrap>GLADEWATER MUNI</td>
<td nowrap>GLADEWATER</td>
<td nowrap>TX</td>
<td nowrap>32-31-43.819N</td>
 
<td nowrap>32</td>
<td nowrap>31</td>
<td nowrap>43.8190002441406</td>
<td nowrap>N</td>
<td nowrap>094-58-18.284W</td>
<td nowrap>94</td>
<td nowrap>58</td>
<td nowrap>18.2840003967285</td>
<td nowrap>W</td>
 
<td nowrap>23948.*A</td>
<td nowrap></td>
</tr>
<tr onmouseover="this.style.background='#EEEEEE';" onmouseout="this.style.background='';">
<td class="td1">07G</td>
<td nowrap>FITCH H BEACH</td>
<td nowrap>CHARLOTTE</td>
<td nowrap>MI</td>
<td nowrap>42-34-28.231N</td>
<td nowrap>42</td>
 
<td nowrap>34</td>
<td nowrap>28.2310009002686</td>
<td nowrap>N</td>
<td nowrap>084-48-41.153W</td>
<td nowrap>84</td>
<td nowrap>48</td>
<td nowrap>41.1529998779297</td>
<td nowrap>W</td>
<td nowrap>09657.*A</td>
 
<td nowrap></td>
</tr>
<tr onmouseover="this.style.background='#EEEEEE';" onmouseout="this.style.background='';">
<td class="td1">07I</td>
<td nowrap>LAKE MONROE</td>
<td nowrap>BLOOMINGTON</td>
<td nowrap>IN</td>
<td nowrap>39-03-31.175N</td>
<td nowrap>39</td>
<td nowrap>3</td>
 
<td nowrap>31.1749992370605</td>
<td nowrap>N</td>
<td nowrap>086-26-45.976W</td>
<td nowrap>86</td>
<td nowrap>26</td>
<td nowrap>45.976001739502</td>
<td nowrap>W</td>
<td nowrap>05126.2*C</td>
<td nowrap></td>
 
</tr>
<tr onmouseover="this.style.background='#EEEEEE';" onmouseout="this.style.background='';">
<td class="td1">07K</td>
<td nowrap>CENTRAL CITY MUNI</td>
<td nowrap>CENTRAL CITY</td>
<td nowrap>NE</td>
<td nowrap>41-07-00.050N</td>
<td nowrap>41</td>
<td nowrap>7</td>
<td nowrap>0.0500000007450581</td>
 
<td nowrap>N</td>
<td nowrap>098-03-01.211W</td>
<td nowrap>98</td>
<td nowrap>3</td>
<td nowrap>1.21099996566772</td>
<td nowrap>W</td>
<td nowrap>12671.2*A</td>
<td nowrap></td>
</tr>
<tr onmouseover="this.style.background='#EEEEEE';" onmouseout="this.style.background='';">
 
<td class="td1">07N</td>
<td nowrap>BERMUDIAN VALLEY AIRPARK</td>
<td nowrap>KRALLTOWN</td>
<td nowrap>PA</td>
<td nowrap>40-01-00.342N</td>
<td nowrap>40</td>
<td nowrap>1</td>
<td nowrap>0.342000007629395</td>
<td nowrap>N</td>
 
<td nowrap>077-00-13.920W</td>
<td nowrap>77</td>
<td nowrap></td>
<td nowrap>13.9200000762939</td>
<td nowrap>W</td>
<td nowrap>20678.*A</td>
<td nowrap></td>
</tr>
<tr onmouseover="this.style.background='#EEEEEE';" onmouseout="this.style.background='';">
<td class="td1">07R</td>
<td nowrap>BISHOP MUNI</td>
 
<td nowrap>BISHOP</td>
<td nowrap>TX</td>
<td nowrap>27-36-37.115N</td>
<td nowrap>27</td>
<td nowrap>36</td>
<td nowrap>37.1150016784668</td>
<td nowrap>N</td>
<td nowrap>097-45-06.985W</td>
<td nowrap>97</td>
 
<td nowrap>45</td>
<td nowrap>6.9850001335144</td>
<td nowrap>W</td>
<td nowrap>23442.*A</td>
<td nowrap></td>
</tr>
<tr onmouseover="this.style.background='#EEEEEE';" onmouseout="this.style.background='';">
<td class="td1">07S</td>
<td nowrap>DEER PARK</td>
<td nowrap>DEER PARK</td>
 
<td nowrap>WA</td>
<td nowrap>47-58-00.2N</td>
<td nowrap>47</td>
<td nowrap>58</td>
<td nowrap>0.200000002980232</td>
<td nowrap>N</td>
<td nowrap>117-25-36.8W</td>
<td nowrap>117</td>
<td nowrap>25</td>
 
<td nowrap>36.7999992370605</td>
<td nowrap>W</td>
<td nowrap>26184.*A</td>
<td nowrap></td>
</tr>
<tr onmouseover="this.style.background='#EEEEEE';" onmouseout="this.style.background='';">
<td class="td1">07V</td>
<td nowrap>CUCHARA VALLEY AT LA VETA</td>
<td nowrap>LA VETA</td>
<td nowrap>CO</td>
 
<td nowrap>37-31-25.768N</td>
<td nowrap>37</td>
<td nowrap>31</td>
<td nowrap>25.7679996490479</td>
<td nowrap>N</td>
<td nowrap>105-00-33.367W</td>
<td nowrap>105</td>
<td nowrap></td>
<td nowrap>33.367000579834</td>
 
<td nowrap>W</td>
<td nowrap>02659.*A</td>
<td nowrap></td>
</tr>
<tr onmouseover="this.style.background='#EEEEEE';" onmouseout="this.style.background='';">
<td class="td1">07Y</td>
<td nowrap>HILL CITY-QUADNA MOUNTAIN</td>
<td nowrap>HILL CITY</td>
<td nowrap>MN</td>
<td nowrap>46-57-19.827N</td>
 
<td nowrap>46</td>
<td nowrap>57</td>
<td nowrap>19.8269996643066</td>
<td nowrap>N</td>
<td nowrap>093-35-48.827W</td>
<td nowrap>93</td>
<td nowrap>35</td>
<td nowrap>48.8269996643066</td>
<td nowrap>W</td>
 
<td nowrap>10738.5*A</td>
<td nowrap></td>
</tr>
<tr onmouseover="this.style.background='#EEEEEE';" onmouseout="this.style.background='';">
<td class="td1">08A</td>
<td nowrap>WETUMPKA MUNI</td>
<td nowrap>WETUMPKA</td>
<td nowrap>AL</td>
<td nowrap>32-31-45.982N</td>
<td nowrap>32</td>
 
<td nowrap>31</td>
<td nowrap>45.9819984436035</td>
<td nowrap>N</td>
<td nowrap>086-19-41.597W</td>
<td nowrap>86</td>
<td nowrap>19</td>
<td nowrap>41.5970001220703</td>
<td nowrap>W</td>
<td nowrap>00590.*A</td>
 
<td nowrap></td>
</tr>
<tr onmouseover="this.style.background='#EEEEEE';" onmouseout="this.style.background='';">
<td class="td1">08AK</td>
<td nowrap>ATMAUTLUAK</td>
<td nowrap>ATMAUTLUAK</td>
<td nowrap>AK</td>
<td nowrap>60-52-00.284N</td>
<td nowrap>60</td>
<td nowrap>52</td>
 
<td nowrap>0.284000009298325</td>
<td nowrap>N</td>
<td nowrap>162-16-23.300W</td>
<td nowrap>162</td>
<td nowrap>16</td>
<td nowrap>23.2999992370605</td>
<td nowrap>W</td>
<td nowrap>50044.*A</td>
<td nowrap></td>
 
</tr>
<tr onmouseover="this.style.background='#EEEEEE';" onmouseout="this.style.background='';">
<td class="td1">08B</td>
<td nowrap>MERRYMEETING FIELD</td>
<td nowrap>BOWDOINHAM</td>
<td nowrap>ME</td>
<td nowrap>44-00-00.279N</td>
<td nowrap>44</td>
<td nowrap></td>
<td nowrap>0.279000014066696</td>
 
<td nowrap>N</td>
<td nowrap>069-53-13.177W</td>
<td nowrap>69</td>
<td nowrap>53</td>
<td nowrap>13.1770000457764</td>
<td nowrap>W</td>
<td nowrap>07867.*A</td>
<td nowrap></td>
</tr>
<tr onmouseover="this.style.background='#EEEEEE';" onmouseout="this.style.background='';">
 
<td class="td1">08C</td>
<td nowrap>RIVERVIEW</td>
<td nowrap>JENISON</td>
<td nowrap>MI</td>
<td nowrap>42-56-09.090N</td>
<td nowrap>42</td>
<td nowrap>56</td>
<td nowrap>9.09000015258789</td>
<td nowrap>N</td>
 
<td nowrap>085-48-18.127W</td>
<td nowrap>85</td>
<td nowrap>48</td>
<td nowrap>18.1270008087158</td>
<td nowrap>W</td>
<td nowrap>09978.*A</td>
<td nowrap></td>
</tr>
<tr onmouseover="this.style.background='#EEEEEE';" onmouseout="this.style.background='';">
<td class="td1">08D</td>
 
<td nowrap>STANLEY MUNI</td>
<td nowrap>STANLEY</td>
<td nowrap>ND</td>
<td nowrap>48-18-03N</td>
<td nowrap>48</td>
<td nowrap>18</td>
<td nowrap>3</td>
<td nowrap>N</td>
<td nowrap>102-24-25W</td>
 
<td nowrap>102</td>
<td nowrap>24</td>
<td nowrap>25</td>
<td nowrap>W</td>
<td nowrap>17463.01*A</td>
<td nowrap></td>
</tr>
<tr onmouseover="this.style.background='#EEEEEE';" onmouseout="this.style.background='';">
<td class="td1">08F</td>
<td nowrap>CITY OF COALGATE</td>
 
<td nowrap>COALGATE</td>
<td nowrap>OK</td>
<td nowrap>34-31-54.332N</td>
<td nowrap>34</td>
<td nowrap>31</td>
<td nowrap>54.3320007324219</td>
<td nowrap>N</td>
<td nowrap>096-13-58.994W</td>
<td nowrap>96</td>
 
<td nowrap>13</td>
<td nowrap>58.9939994812012</td>
<td nowrap>W</td>
<td nowrap>18888.*A</td>
<td nowrap></td>
</tr>
<tr onmouseover="this.style.background='#EEEEEE';" onmouseout="this.style.background='';">
<td class="td1">08G</td>
<td nowrap>SALT FORK LODGE</td>
<td nowrap>CAMBRIDGE</td>
 
<td nowrap>OH</td>
<td nowrap>40-06-39.255N</td>
<td nowrap>40</td>
<td nowrap>6</td>
<td nowrap>39.2550010681152</td>
<td nowrap>N</td>
<td nowrap>081-31-34.430W</td>
<td nowrap>81</td>
<td nowrap>31</td>
 
<td nowrap>34.4300003051758</td>
<td nowrap>W</td>
<td nowrap>17668.4*H</td>
<td nowrap></td>
</tr>
<tr onmouseover="this.style.background='#EEEEEE';" onmouseout="this.style.background='';">
<td class="td1">08K</td>
<td nowrap>HARVARD STATE</td>
<td nowrap>HARVARD</td>
<td nowrap>NE</td>
 
<td nowrap>40-39-03.111N</td>
<td nowrap>40</td>
<td nowrap>39</td>
<td nowrap>3.11100006103516</td>
<td nowrap>N</td>
<td nowrap>098-04-46.482W</td>
<td nowrap>98</td>
<td nowrap>4</td>
<td nowrap>46.4819984436035</td>
 
<td nowrap>W</td>
<td nowrap>12753.*A</td>
<td nowrap></td>
</tr>
<tr onmouseover="this.style.background='#EEEEEE';" onmouseout="this.style.background='';">
<td class="td1">08M</td>
<td nowrap>CARTHAGE-LEAKE COUNTY</td>
<td nowrap>CARTHAGE</td>
<td nowrap>MS</td>
<td nowrap>32-45-40.486N</td>
 
<td nowrap>32</td>
<td nowrap>45</td>
<td nowrap>40.4860000610352</td>
<td nowrap>N</td>
<td nowrap>089-31-48.257W</td>
<td nowrap>89</td>
<td nowrap>31</td>
<td nowrap>48.2569999694824</td>
<td nowrap>W</td>
 
<td nowrap>11174.11*A</td>
<td nowrap></td>
</tr>
<tr onmouseover="this.style.background='#EEEEEE';" onmouseout="this.style.background='';">
<td class="td1">08N</td>
<td nowrap>KELLER BROTHERS</td>
<td nowrap>LEBANON</td>
<td nowrap>PA</td>
<td nowrap>40-17-30.332N</td>
<td nowrap>40</td>
 
<td nowrap>17</td>
<td nowrap>30.3320007324219</td>
<td nowrap>N</td>
<td nowrap>076-19-43.843W</td>
<td nowrap>76</td>
<td nowrap>19</td>
<td nowrap>43.8429985046387</td>
<td nowrap>W</td>
<td nowrap>20736.*A</td>
 
<td nowrap></td>
</tr>
<tr onmouseover="this.style.background='#EEEEEE';" onmouseout="this.style.background='';">
<td class="td1">08NY</td>
<td nowrap>SHARON</td>
<td nowrap>SHARON SPRINGS</td>
<td nowrap>NY</td>
<td nowrap>42-46-42.267N</td>
<td nowrap>42</td>
<td nowrap>46</td>
 
<td nowrap>42.2669982910156</td>
<td nowrap>N</td>
<td nowrap>074-34-39.504W</td>
<td nowrap>74</td>
<td nowrap>34</td>
<td nowrap>39.5040016174316</td>
<td nowrap>W</td>
<td nowrap>16171.*A</td>
<td nowrap></td>
 
</tr>
<tr onmouseover="this.style.background='#EEEEEE';" onmouseout="this.style.background='';">
<td class="td1">08R</td>
<td nowrap>RICHMOND</td>
<td nowrap>WEST KINGSTON</td>
<td nowrap>RI</td>
<td nowrap>41-29-20.361N</td>
<td nowrap>41</td>
<td nowrap>29</td>
<td nowrap>20.3610000610352</td>
 
<td nowrap>N</td>
<td nowrap>071-37-13.228W</td>
<td nowrap>71</td>
<td nowrap>37</td>
<td nowrap>13.2279996871948</td>
<td nowrap>W</td>
<td nowrap>22077.*A</td>
<td nowrap></td>
</tr>
<tr onmouseover="this.style.background='#EEEEEE';" onmouseout="this.style.background='';">
 
<td class="td1">08U</td>
<td nowrap>STEVENS-CROSBY</td>
<td nowrap>NORTH FORK</td>
<td nowrap>NV</td>
<td nowrap>41-30-56.669N</td>
<td nowrap>41</td>
<td nowrap>30</td>
<td nowrap>56.6689987182617</td>
<td nowrap>N</td>
 
<td nowrap>115-51-35.295W</td>
<td nowrap>115</td>
<td nowrap>51</td>
<td nowrap>35.2949981689453</td>
<td nowrap>W</td>
<td nowrap>13100.21*A</td>
<td nowrap></td>
</tr>
<tr onmouseover="this.style.background='#EEEEEE';" onmouseout="this.style.background='';">
<td class="td1">09A</td>
 
<td nowrap>BUTLER-CHOCTAW COUNTY</td>
<td nowrap>BUTLER</td>
<td nowrap>AL</td>
<td nowrap>32-07-09.527N</td>
<td nowrap>32</td>
<td nowrap>7</td>
<td nowrap>9.52700042724609</td>
<td nowrap>N</td>
<td nowrap>088-07-38.865W</td>
 
<td nowrap>88</td>
<td nowrap>7</td>
<td nowrap>38.8650016784668</td>
<td nowrap>W</td>
<td nowrap>00199.1*A</td>
<td nowrap></td>
</tr>
<tr onmouseover="this.style.background='#EEEEEE';" onmouseout="this.style.background='';">
<td class="td1">09AK</td>
<td nowrap>LARSEN BAY</td>
 
<td nowrap>LARSEN BAY</td>
<td nowrap>AK</td>
<td nowrap>57-32-06.384N</td>
<td nowrap>57</td>
<td nowrap>32</td>
<td nowrap>6.38399982452393</td>
<td nowrap>N</td>
<td nowrap>153-58-42.301W</td>
<td nowrap>153</td>
 
<td nowrap>58</td>
<td nowrap>42.3009986877441</td>
<td nowrap>W</td>
<td nowrap>50439.71*A</td>
<td nowrap></td>
</tr>
<tr onmouseover="this.style.background='#EEEEEE';" onmouseout="this.style.background='';">
<td class="td1">09C</td>
<td nowrap>AUSTIN LAKE</td>
<td nowrap>KALAMAZOO</td>
 
<td nowrap>MI</td>
<td nowrap>42-09-45.159N</td>
<td nowrap>42</td>
<td nowrap>9</td>
<td nowrap>45.1590003967285</td>
<td nowrap>N</td>
<td nowrap>085-32-44.998W</td>
<td nowrap>85</td>
<td nowrap>32</td>
 
<td nowrap>44.9980010986328</td>
<td nowrap>W</td>
<td nowrap>09985.*A</td>
<td nowrap></td>
</tr>
<tr onmouseover="this.style.background='#EEEEEE';" onmouseout="this.style.background='';">
<td class="td1">09I</td>
<td nowrap>DELPHOS</td>
<td nowrap>DELPHOS</td>
<td nowrap>OH</td>
 
<td nowrap>40-49-15.179N</td>
<td nowrap>40</td>
<td nowrap>49</td>
<td nowrap>15.1789999008179</td>
<td nowrap>N</td>
<td nowrap>084-18-44.824W</td>
<td nowrap>84</td>
<td nowrap>18</td>
<td nowrap>44.8240013122559</td>
 
<td nowrap>W</td>
<td nowrap>17851.*A</td>
<td nowrap></td>
</tr>
<tr onmouseover="this.style.background='#EEEEEE';" onmouseout="this.style.background='';">
<td class="td1">09J</td>
<td nowrap>JEKYLL ISLAND</td>
<td nowrap>JEKYLL ISLAND</td>
<td nowrap>GA</td>
<td nowrap>31-04-28.103N</td>
 
<td nowrap>31</td>
<td nowrap>4</td>
<td nowrap>28.1030006408691</td>
<td nowrap>N</td>
<td nowrap>081-25-40.016W</td>
<td nowrap>81</td>
<td nowrap>25</td>
<td nowrap>40.015998840332</td>
<td nowrap>W</td>
 
<td nowrap>03855.4*A</td>
<td nowrap></td>
</tr>
<tr onmouseover="this.style.background='#EEEEEE';" onmouseout="this.style.background='';">
<td class="td1">09K</td>
<td nowrap>SARGENT MUNI</td>
<td nowrap>SARGENT</td>
<td nowrap>NE</td>
<td nowrap>41-38-13.023N</td>
<td nowrap>41</td>
 
<td nowrap>38</td>
<td nowrap>13.0229997634888</td>
<td nowrap>N</td>
<td nowrap>099-20-25.373W</td>
<td nowrap>99</td>
<td nowrap>20</td>
<td nowrap>25.3729991912842</td>
<td nowrap>W</td>
<td nowrap>12911.*A</td>
 
<td nowrap></td>
</tr>
<tr onmouseover="this.style.background='#EEEEEE';" onmouseout="this.style.background='';">
<td class="td1">09M</td>
<td nowrap>CHARLESTON MUNI</td>
<td nowrap>CHARLESTON</td>
<td nowrap>MS</td>
<td nowrap>33-59-29.408N</td>
<td nowrap>33</td>
<td nowrap>59</td>
 
<td nowrap>29.4080009460449</td>
<td nowrap>N</td>
<td nowrap>090-04-41.322W</td>
<td nowrap>90</td>
<td nowrap>4</td>
<td nowrap>41.3219985961914</td>
<td nowrap>W</td>
<td nowrap>11179.1*A</td>
<td nowrap></td>
 
</tr>
<tr onmouseover="this.style.background='#EEEEEE';" onmouseout="this.style.background='';">
<td class="td1">09N</td>
<td nowrap>AIRHAVEN</td>
<td nowrap>STAATSBURG</td>
<td nowrap>NY</td>
<td nowrap>41-49-57.335N</td>
<td nowrap>41</td>
<td nowrap>49</td>
<td nowrap>57.3349990844727</td>
 
<td nowrap>N</td>
<td nowrap>073-52-33.484W</td>
<td nowrap>73</td>
<td nowrap>52</td>
<td nowrap>33.484001159668</td>
<td nowrap>W</td>
<td nowrap>16246.*A</td>
<td nowrap></td>
</tr>
<tr onmouseover="this.style.background='#EEEEEE';" onmouseout="this.style.background='';">
 
<td class="td1">09R</td>
<td nowrap>TYLER COUNTY</td>
<td nowrap>WOODVILLE</td>
<td nowrap>TX</td>
<td nowrap>30-46-30.722N</td>
<td nowrap>30</td>
<td nowrap>46</td>
<td nowrap>30.7220001220703</td>
<td nowrap>N</td>
 
<td nowrap>094-27-30.717W</td>
<td nowrap>94</td>
<td nowrap>27</td>
<td nowrap>30.7169990539551</td>
<td nowrap>W</td>
<td nowrap>25065.*A</td>
<td nowrap></td>
</tr>
<tr onmouseover="this.style.background='#EEEEEE';" onmouseout="this.style.background='';">
<td class="td1">09S</td>
 
<td nowrap>SULLIVAN LAKE STATE</td>
<td nowrap>METALINE FALLS</td>
<td nowrap>WA</td>
<td nowrap>48-50-29.719N</td>
<td nowrap>48</td>
<td nowrap>50</td>
<td nowrap>29.7189998626709</td>
<td nowrap>N</td>
<td nowrap>117-17-03.869W</td>
 
<td nowrap>117</td>
<td nowrap>17</td>
<td nowrap>3.86899995803833</td>
<td nowrap>W</td>
<td nowrap>26300.*A</td>
<td nowrap></td>
</tr>
<tr onmouseover="this.style.background='#EEEEEE';" onmouseout="this.style.background='';">
<td class="td1">09Y</td>
<td nowrap>WIPLINE</td>
 
<td nowrap>INVER GROVE HGTS</td>
<td nowrap>MN</td>
<td nowrap>44-48-59.879N</td>
<td nowrap>44</td>
<td nowrap>48</td>
<td nowrap>59.8790016174316</td>
<td nowrap>N</td>
<td nowrap>093-00-55.769W</td>
<td nowrap>93</td>
 
<td nowrap></td>
<td nowrap>55.7690010070801</td>
<td nowrap>W</td>
<td nowrap>10749.51*C</td>
<td nowrap></td>
</tr>
<tr onmouseover="this.style.background='#EEEEEE';" onmouseout="this.style.background='';">
<td class="td1">0A2</td>
<td nowrap>HESTER MEMORIAL</td>
<td nowrap>CALHOUN FALLS</td>
<td nowrap>SC</td>
 
<td nowrap>34-05-25.416N</td>
<td nowrap>34</td>
<td nowrap>5</td>
<td nowrap>25.4160003662109</td>
<td nowrap>N</td>
<td nowrap>082-34-04.472W</td>
<td nowrap>82</td>
<td nowrap>34</td>
<td nowrap>4.47200012207031</td>
 
<td nowrap>W</td>
<td nowrap>22159.1*A</td>
<td nowrap></td>
</tr>
<tr onmouseover="this.style.background='#EEEEEE';" onmouseout="this.style.background='';">
<td class="td1">0A3</td>
<td nowrap>SMITHVILLE MUNI</td>
<td nowrap>SMITHVILLE</td>
<td nowrap>TN</td>
<td nowrap>35-59-07.123N</td>
 
<td nowrap>35</td>
<td nowrap>59</td>
<td nowrap>7.1230001449585</td>
<td nowrap>N</td>
<td nowrap>085-48-33.545W</td>
<td nowrap>85</td>
<td nowrap>48</td>
<td nowrap>33.5449981689453</td>
<td nowrap>W</td>
 
<td nowrap>23187.2*A</td>
<td nowrap></td>
</tr>
<tr onmouseover="this.style.background='#EEEEEE';" onmouseout="this.style.background='';">
<td class="td1">0A4</td>
<td nowrap>JOHNSON CITY</td>
<td nowrap>JOHNSON CITY</td>
<td nowrap>TN</td>
<td nowrap>36-21-49.380N</td>
<td nowrap>36</td>
 
<td nowrap>21</td>
<td nowrap>49.3800010681152</td>
<td nowrap>N</td>
<td nowrap>082-18-32.494W</td>
<td nowrap>82</td>
<td nowrap>18</td>
<td nowrap>32.4939994812012</td>
<td nowrap>W</td>
<td nowrap>23034.*S</td>
 
<td nowrap></td>
</tr>
<tr onmouseover="this.style.background='#EEEEEE';" onmouseout="this.style.background='';">
<td class="td1">0A7</td>
<td nowrap>HENDERSONVILLE</td>
<td nowrap>HENDERSONVILLE</td>
<td nowrap>NC</td>
<td nowrap>35-18-27.420N</td>
<td nowrap>35</td>
<td nowrap>18</td>
 
<td nowrap>27.4200000762939</td>
<td nowrap>N</td>
<td nowrap>082-25-59.427W</td>
<td nowrap>82</td>
<td nowrap>25</td>
<td nowrap>59.4269981384277</td>
<td nowrap>W</td>
<td nowrap>16785.*A</td>
<td nowrap></td>
 
</tr>
<tr onmouseover="this.style.background='#EEEEEE';" onmouseout="this.style.background='';">
<td class="td1">0A8</td>
<td nowrap>BIBB COUNTY</td>
<td nowrap>CENTREVILLE</td>
<td nowrap>AL</td>
<td nowrap>32-56-12.446N</td>
<td nowrap>32</td>
<td nowrap>56</td>
<td nowrap>12.4460000991821</td>
 
<td nowrap>N</td>
<td nowrap>087-05-19.979W</td>
<td nowrap>87</td>
<td nowrap>5</td>
<td nowrap>19.9790000915527</td>
<td nowrap>W</td>
<td nowrap>00218.7*A</td>
<td nowrap></td>
</tr>
<tr onmouseover="this.style.background='#EEEEEE';" onmouseout="this.style.background='';">
 
<td class="td1">0A9</td>
<td nowrap>ELIZABETHTON MUNI</td>
<td nowrap>ELIZABETHTON</td>
<td nowrap>TN</td>
<td nowrap>36-22-15.395N</td>
<td nowrap>36</td>
<td nowrap>22</td>
<td nowrap>15.3950004577637</td>
<td nowrap>N</td>
 
<td nowrap>082-10-25.468W</td>
<td nowrap>82</td>
<td nowrap>10</td>
<td nowrap>25.4680004119873</td>
<td nowrap>W</td>
<td nowrap>22960.2*A</td>
<td nowrap></td>
</tr>
<tr onmouseover="this.style.background='#EEEEEE';" onmouseout="this.style.background='';">
<td class="td1">0B1</td>
 
<td nowrap>COL DYKE FIELD</td>
<td nowrap>BETHEL</td>
<td nowrap>ME</td>
<td nowrap>44-25-30.232N</td>
<td nowrap>44</td>
<td nowrap>25</td>
<td nowrap>30.2320003509521</td>
<td nowrap>N</td>
<td nowrap>070-48-28.252W</td>
 
<td nowrap>70</td>
<td nowrap>48</td>
<td nowrap>28.2520008087158</td>
<td nowrap>W</td>
<td nowrap>07840.*A</td>
<td nowrap></td>
</tr>
<tr onmouseover="this.style.background='#EEEEEE';" onmouseout="this.style.background='';">
<td class="td1">0B2</td>
<td nowrap>BREWER</td>
 
<td nowrap>BREWER</td>
<td nowrap>ME</td>
<td nowrap>44-45-49.258N</td>
<td nowrap>44</td>
<td nowrap>45</td>
<td nowrap>49.257999420166</td>
<td nowrap>N</td>
<td nowrap>068-46-04.129W</td>
<td nowrap>68</td>
 
<td nowrap>46</td>
<td nowrap>4.12900018692017</td>
<td nowrap>W</td>
<td nowrap>07870.*A</td>
<td nowrap></td>
</tr>
</table>
 
</div>
 
<br><br>
</div>
  <script type="text/javascript"> 
  //****Copywrite CoastWorx http://www.coastworx.com Version 1.1******
  //****Please make a donation if you wish to remove this notice!******
  var freezeRow=2; //change to row to freeze at
  var freezeCol=2; //change to column to freeze at
  var myRow=freezeRow;
  var myCol=freezeCol;
  var speed=100; //timeout speed
  var myTable;
  var noRows;
  var myCells,ID;
 
 
 
function setUp(){
	if(!myTable){myTable=document.getElementById("t1");}
 	myCells = myTable.rows[0].cells.length;
	noRows=myTable.rows.length;
 
	for( var x = 0; x < myTable.rows[0].cells.length; x++ ) {
		colWdth=myTable.rows[0].cells[x].offsetWidth;
		myTable.rows[0].cells[x].setAttribute("width",colWdth-4);
 
	}
}
 
 
function right(up){
	if(up){window.clearTimeout(ID);return;}
	if(!myTable){setUp();}
 
	if(myCol<(myCells)){
		for( var x = 0; x < noRows; x++ ) {
			myTable.rows[x].cells[myCol].style.display="";
		}
		if(myCol >freezeCol){myCol--;}
		ID = window.setTimeout('right()',speed);
	}
}
 
function left(up){
	if(up){window.clearTimeout(ID);return;}
	if(!myTable){setUp();}
 
	if(myCol<(myCells-1)){
		for( var x = 0; x < noRows; x++ ) {
			myTable.rows[x].cells[myCol].style.display="none";
		}
		myCol++
		ID = window.setTimeout('left()',speed);
 
	}
}
 
function down(up){
	if(up){window.clearTimeout(ID);return;}
	if(!myTable){setUp();}
 
	if(myRow<(noRows-1)){
			myTable.rows[myRow].style.display="none";
			myRow++	;
 
			ID = window.setTimeout('down()',speed);
	}
}
 
function upp(up){
	if(up){window.clearTimeout(ID);return;}
	if(!myTable){setUp();}
	if(myRow<=noRows){
		myTable.rows[myRow].style.display="";
		if(myRow >freezeRow){myRow--;}
		ID = window.setTimeout('upp()',speed);
	}
}
 
</script>


	</body>

</html>
