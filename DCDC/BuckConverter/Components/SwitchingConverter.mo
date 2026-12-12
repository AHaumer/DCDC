within DCDC.BuckConverter.Components;
model SwitchingConverter "Switching Buck converter"
  extends DCDC.PartialComponents.PartialSwitchingConverter(iDC2(start=0),
    v2DutyCycle(topology=DCDC.Types.Topology.Buck));
  Modelica.Blocks.Interfaces.RealInput vRef annotation (Placement(
        transformation(
        extent={{-20,-20},{20,20}},
        rotation=90,
        origin={0,-120})));
  Modelica.Electrical.Analog.Ideal.IdealGTOThyristor mosFet
    annotation (Placement(transformation(extent={{-20,70},{0,50}})));
  Modelica.Electrical.Analog.Ideal.IdealDiode diode annotation (Placement(
        transformation(
        extent={{-10,-10},{10,10}},
        rotation=90,
        origin={50,-10})));
  Modelica.Electrical.Analog.Basic.Inductor inductor(i(fixed=false), L=data.L)
    annotation (Placement(transformation(extent={{60,50},{80,70}})));
  DCDC.Components.SwitchingPWM pwm(fSw=data.fSw) annotation (Placement(
        transformation(
        extent={{-10,-10},{10,10}},
        origin={0,20},
        rotation=90)));
equation
  connect(mosFet.n, inductor.p)
    annotation (Line(points={{0,60},{60,60}}, color={0,0,255}));
  connect(inductor.n, dc_p2)
    annotation (Line(points={{80,60},{100,60}}, color={0,0,255}));
  connect(mosFet.n, diode.n)
    annotation (Line(points={{0,60},{50,60},{50,0}},  color={0,0,255}));
  connect(dc_p1, mosFet.p)
    annotation (Line(points={{-100,60},{-20,60}}, color={0,0,255}));
  connect(dc_n1, dc_n2)
    annotation (Line(points={{-100,-60},{100,-60}}, color={0,0,255}));
  connect(dc_n2, diode.p)
    annotation (Line(points={{100,-60},{50,-60},{50,-20}}, color={0,0,255}));
  connect(pwm.y, mosFet.fire)
    annotation (Line(points={{0,31},{0,48}}, color={255,0,255}));
  connect(v2DutyCycle.y, pwm.u)
    annotation (Line(points={{0,-69},{0,8}}, color={0,0,127}));
  annotation (Icon(coordinateSystem(preserveAspectRatio=false), graphics={
          Polygon(points={{-60,80},{60,0},{-60,-80},{-60,80}}, lineColor={255,0,
              255}), Line(points={{60,80},{60,-80}}, color={255,0,255}),
        Text(
          extent={{-100,20},{80,-10}},
          textColor={0,0,0},
          textString="Buck")}),
                                                                 Diagram(
        coordinateSystem(preserveAspectRatio=false)),
    Documentation(info="<html>
<p>
Adds the necessary components to the partial model for the structure of a buck converter.
</p>
</html>"));
end SwitchingConverter;
