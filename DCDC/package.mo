within ;
package DCDC "DC/DC converters"
  extends Modelica.Icons.Package;
  import Modelica.Units.SI;

  annotation (uses(Modelica(version="4.1.0")),
    version="1.x.x dev",
    versionDate="2026-xx-xx", Documentation(info="<html>
<p>
This is a demonstration of step-up (boost), step-down (buck) and 4-quadrant (H-bridge) converters.
</p>
<p>
&copy; <a href=\"mailto:anton.haumer@oth-regensburg.de\">Anton.Haumer@OTH-Regensburg.de</a>
</p>
</html>"),
    Icon(graphics={Line(points={{-92,-92},{92,92}}, color={0,0,0}),
        Line(points={{-80,56},{-40,56}}, color={0,0,0}),
        Line(points={{-80,44},{-64,44}}, color={0,0,0}),
        Line(points={{-56,44},{-40,44}}, color={0,0,0}),
        Line(points={{40,-44},{80,-44}}, color={0,0,0}),
        Line(points={{40,-56},{56,-56}}, color={0,0,0}),
        Line(points={{64,-56},{80,-56}}, color={0,0,0})}));
end DCDC;
