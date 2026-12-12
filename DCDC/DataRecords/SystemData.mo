within DCDC.DataRecords;
record SystemData "System parameter record"
  extends Modelica.Icons.Record;
  parameter SI.Voltage VSource=24 "Source voltage";
  parameter SI.Frequency fSw=50e3 "Switching frequency";
  parameter SI.Resistance R=6 "Load resistance";
  parameter SI.Voltage VLoad=12 "Load voltage";
  parameter Real d=VLoad/VSource "Duty cycle";
  parameter SI.Current ILoad=VLoad/R "Load current";
  parameter SI.Current ISource=d*ILoad "Source current";
  parameter SI.Inductance L=500e-6 "Storage inductor"
    annotation(Dialog(group="Optional"));
  parameter SI.Capacitance C=40e-6 "Smoothing capacitor"
    annotation(Dialog(group="Optional"));
  annotation(defaultComponentPrefixes="parameter", Documentation(info="<html>
<p>
Aggregates the parameters of a DC/DC converter.
</p>
<h4>Note:</h4>
<p>
The formulas for duty cycle <code>d = VLoad / VSource</code> and source current <code>ISource = d * ILoad</code> are suited for buck converter and H-bridge,<br> 
but they have to be adapted for other converter topolgies, e.g. boost converter: 
duty cycle <code>d = 1 - VSource / VLoad</code> and source current <code>ISource = ILoad / (1 - d)</code>.
</p>
</html>"));
end SystemData;
