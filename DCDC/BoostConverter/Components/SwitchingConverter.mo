within DCDC.BoostConverter.Components;
model SwitchingConverter "Switching Boost converter"
  extends DCDC.PartialComponents.PartialSwitchingConverter(iDC1(start=0),
    v2DutyCycle(topology=DCDC.Types.Topology.Boost));
  Modelica.Blocks.Interfaces.RealInput vRef annotation (Placement(
        transformation(
        extent={{-20,-20},{20,20}},
        rotation=90,
        origin={0,-120})));
  Modelica.Electrical.Analog.Ideal.IdealGTOThyristor mosFet
    annotation (Placement(transformation(extent={{-10,10},{10,-10}},
        origin={40,-10},
        rotation=270)));
  Modelica.Electrical.Analog.Ideal.IdealDiode diode annotation (Placement(
        transformation(
        extent={{-10,-10},{10,10}},
        rotation=90,
        origin={40,50})));
  Modelica.Electrical.Analog.Basic.Inductor inductor(i(fixed=false), L=data.L)
    annotation (Placement(transformation(extent={{0,10},{20,30}})));
  DCDC.Components.SwitchingPWM pwm(fSw=data.fSw) annotation (Placement(
        transformation(
        extent={{-10,-10},{10,10}},
        rotation=90,
        origin={0,-40})));
equation
  connect(dc_n1, dc_n2)
    annotation (Line(points={{-100,-60},{100,-60}}, color={0,0,255}));
  connect(v2DutyCycle.y, pwm.u)
    annotation (Line(points={{0,-69},{0,-52}},
                                             color={0,0,127}));
  connect(dc_p1, inductor.p)
    annotation (Line(points={{-100,60},{-100,20},{0,20}}, color={0,0,255}));
  connect(diode.n, dc_p2)
    annotation (Line(points={{40,60},{100,60}},         color={0,0,255}));
  connect(mosFet.n, dc_n2)
    annotation (Line(points={{40,-20},{40,-60},{100,-60}}, color={0,0,255}));
  connect(diode.p, mosFet.p)
    annotation (Line(points={{40,40},{40,0}},  color={0,0,255}));
  connect(pwm.y, mosFet.fire)
    annotation (Line(points={{0,-29},{0,-20},{28,-20}}, color={255,0,255}));
  connect(inductor.n, mosFet.p)
    annotation (Line(points={{20,20},{40,20},{40,0}},  color={0,0,255}));
  annotation (Icon(coordinateSystem(preserveAspectRatio=false), graphics={
          Polygon(points={{-60,80},{60,0},{-60,-80},{-60,80}}, lineColor={255,0,
              255}), Line(points={{60,80},{60,-80}}, color={255,0,255}),
        Text(
          extent={{-100,20},{80,-10}},
          textColor={0,0,0},
          textString="Boost")}),
                                                                 Diagram(
        coordinateSystem(preserveAspectRatio=false)),
    Documentation(info="<html>
<p>
Adds the necessary components to the partial model for the structure of a boost converter.
</p>
</html>"));
end SwitchingConverter;
