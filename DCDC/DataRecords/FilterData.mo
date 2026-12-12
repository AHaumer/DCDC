within DCDC.DataRecords;
record FilterData "LC-filter parameter record"
  extends Modelica.Icons.Record;
  parameter SI.Capacitance CF=40e-6 "Filter capacitance";
  parameter SI.Inductance LF=25e-6 "Filter inductance";
  parameter SI.Capacitance CD=160e-6 "Damping capacitance";
  parameter SI.Resistance RD=1 "Damping resistance";
  annotation(defaultComponentPrefixes="parameter", Icon(graphics={Text(
          extent={{-90,-10},{90,-40}},
          textColor={0,0,0},
          textString="LC-Filter")}),
    Documentation(info="<html>
<p>
Aggregates the parameters of the <a href=\"modelica://DCDC.Components.Filter\">LC-filter</a>.
</p>
</html>"));
end FilterData;
