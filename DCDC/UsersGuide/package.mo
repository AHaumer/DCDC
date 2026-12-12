within DCDC;
package UsersGuide "User's Guide"
  extends Modelica.Icons.Information;

  annotation (
    preferredView="info",
    DocumentationClass=true,
    Documentation(info="<html>
<h4>Overview</h4>
<p>
Power electronic circuits built using standard models from the Modelica Standard Library:
</p>
<ul>
<li>Step-up / Boost  converter</li>
<li>Step-down / Buck converter</li>
<li>4-quadrant / H-bridge converter</li>
</ul>
<p>
in two levels of detail:
</p>
<ul>
<li>Averaging: Implements the relationship between input and output voltages using a power balance.
    These models are quite fast but neglect switching effects.</li>
<li>Switching: Uses power electronic devices (diodes and MOSFETs / transistors / IGBTs) and take switching effects into account, 
    but are less performant due to the necessary event handling.</li>
</ul>
<h4>Note:</h4>
<p>
The averaging circuits do not take into account discontinuous current mode (DCM) at low load currents.
</p>
<p>
The circuits are parameterized using a common <a href=\"modelica://DCDC.DataRecords.SystemData\">data record</a>. 
The formulas for duty cycle <code>d = VLoad / VSource</code> and source current <code>ISource = d * ILoad</code> are suited for buck converter and H-bridge, 
but they have to be adapted for other converter topolgies, e.g. boost converter: 
duty cycle <code>d = 1 - VSource / VLoad</code> and source current <code>ISource = ILoad / (1 - d)</code>.
</p>
</html>"));
end UsersGuide;
